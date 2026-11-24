modalDialog = nil
lastDialogChoices = 0
lastDialogChoice = 0
lastDialogAnswer = 0
local rookgaardObjectives = {
  [86001] = 'Find Santiago',
  [86002] = 'Open the chest and equip your coat',
  [86003] = 'Bring back three cockroach legs',
  [86004] = 'Take a branch to Zirella',
  [86005] = 'Dig for the rope, then find Carlos',
  [86006] = 'Cross the bridge',
  [86007] = 'Explore the village and reach level 8',
  [86008] = 'Find The Oracle in the Academy'
}

function init()
  g_ui.importStyle('modaldialog')

  connect(g_game, { onModalDialog = onModalDialog,
                    onGameEnd = destroyDialog })

  local dialog = rootWidget:recursiveGetChildById('modalDialog')
  if dialog then
    modalDialog = dialog
  end
end

function terminate()
  disconnect(g_game, { onModalDialog = onModalDialog,
                       onGameEnd = destroyDialog })
end

function destroyDialog()
  if modalDialog then
    modalDialog:destroy()
    modalDialog = nil
  end
  g_client.setInputLockWidget(nil)
end

function onModalDialog(id, title, message, buttons, enterButton, escapeButton, choices, priority)
  -- priority parameter is unused, not sure what its use is.
  if modalDialog then
    return
  end

  modalDialog = g_ui.createWidget('ModalDialog', rootWidget)
  g_client.setInputLockWidget(modalDialog)

  local messageLabel = modalDialog:getChildById('messageLabel')
  local choiceList = modalDialog:getChildById('choiceList')
  local choiceScrollbar = modalDialog:getChildById('choiceScrollBar')
  local buttonsPanel = modalDialog:getChildById('buttonsPanel')
  local rookgaardObjective = #choices == 0 and rookgaardObjectives[id]

  modalDialog:setText(title)
  messageLabel:setText(message)
  if rookgaardObjective then
    modalDialog:setColor('#f1d69e')
    local objective = g_ui.createWidget('RookgaardObjective', modalDialog)
    objective:getChildById('objectiveLabel'):setText(rookgaardObjective)
    messageLabel:setMarginTop(64)
    messageLabel:setMarginLeft(0)
    messageLabel:setColor('#e5ddd1')
    buttonsPanel:setHeight(28)
  end
  choiceList:focus()

  local labelHeight
  for i = 1, #choices do
    local choiceId = choices[i][1]
    local choiceName = choices[i][2]

    local label = g_ui.createWidget('ChoiceListLabel', choiceList)
    label.choiceId = choiceId
    label:setText(short_text(choiceName, 28))
    if #choiceName > 28 then
      label:setTooltip(choiceName)
    end
    label:setPhantom(false)
    label:setBackgroundColor(i % 2 == 0 and "#414141" or "#484848")
    label:setActionId(i)
    if not labelHeight then
      labelHeight = label:getHeight()
    end
  end
  if #choices > 0 then
    if g_clock.millis() < lastDialogAnswer + 1000 and lastDialogChoices == #choices then
      choiceList:focusChild(choiceList:getChildByIndex(lastDialogChoice))
    else
      choiceList:focusChild(choiceList:getFirstChild())
    end
  end

  local buttonsWidth = 0
  for i = 1, #buttons do
    local buttonId = buttons[i][1]
    local buttonText = buttons[i][2]

    local button = g_ui.createWidget(rookgaardObjective and 'RookgaardContinueButton' or 'ModalButton', buttonsPanel)
    button:setText(rookgaardObjective and 'Continue' or buttonText)
    button.onClick = function(self)
                       local focusedChoice = choiceList:getFocusedChild()
                       local choice = 0xFF
                       if focusedChoice then
                         choice = focusedChoice.choiceId
                         lastDialogChoice = choiceList:getChildIndex(focusedChoice)
                         lastDialogAnswer = g_clock.millis()
                       end
                       g_game.answerModalDialog(id, buttonId, choice)
                       destroyDialog()
                     end
    buttonsWidth = buttonsWidth + button:getWidth() + button:getMarginLeft() + button:getMarginRight()
  end

  local additionalHeight = 0
  if #choices > 0 then
    choiceList:setVisible(true)
    choiceScrollbar:setVisible(true)

    additionalHeight = math.min(modalDialog.maximumChoices, math.max(modalDialog.minimumChoices, #choices)) * labelHeight
    additionalHeight = additionalHeight + choiceList:getPaddingTop() + choiceList:getPaddingBottom()
  end

  local horizontalPadding = modalDialog:getPaddingLeft() + modalDialog:getPaddingRight()
  buttonsWidth = buttonsWidth + horizontalPadding

  local labelWidth = math.min(600, math.floor(message:len() * 1.5))
  if rookgaardObjective then
    labelWidth = 390
  end
  modalDialog:setWidth(math.min(modalDialog.maximumWidth, math.max(buttonsWidth, labelWidth, modalDialog.minimumWidth)))
  messageLabel:setTextWrap(true)

  modalDialog:setHeight(90 + additionalHeight + messageLabel:getHeight() + (rookgaardObjective and 75 or 0))

  local enterFunc = function()
    local focusedChoice = choiceList:getFocusedChild()
    local choice = 0xFF
    if focusedChoice then
      choice = focusedChoice.choiceId
      lastDialogChoice = choiceList:getChildIndex(focusedChoice)
      lastDialogAnswer = g_clock.millis()
    end
    g_game.answerModalDialog(id, enterButton, choice)
    destroyDialog()
  end

  local escapeFunc = function()
    local focusedChoice = choiceList:getFocusedChild()
    local choice = 0xFF
    if focusedChoice then
      choice = focusedChoice.choiceId
      lastDialogChoice = choiceList:getChildIndex(focusedChoice)
      lastDialogAnswer = g_clock.millis()
    end
    g_game.answerModalDialog(id, escapeButton, choice)
    destroyDialog()
  end

  choiceList.onDoubleClick = enterFunc

  modalDialog.onEnter = enterFunc
  modalDialog.onEscape = escapeFunc

  lastDialogChoices = #choices
end
