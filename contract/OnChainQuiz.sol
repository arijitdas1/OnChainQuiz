// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title OnChainQuiz
 * @dev A simple quiz system where the owner adds questions and answers,
 * and users can submit answers that are verified on-chain.
 */
contract OnChainQuiz {
    address public owner;

    struct Question {
        string questionText;
        bytes32 correctAnswerHash; // Store hash of the correct answer
        bool exists;
    }

    // questionId => Question
    mapping(uint256 => Question) public questions;

    // user => questionId => bool (did they get it right?)
    mapping(address => mapping(uint256 => bool)) public hasAnsweredCorrectly;

    uint256 public totalQuestions;

    event QuestionAdded(uint256 indexed id, string questionText);
    event AnswerSubmitted(address indexed user, uint256 indexed questionId, bool isCorrect);

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can do this");
        _;
    }

    /**
     * @dev Add a new quiz question (owner only).
     * @param _questionText The question being asked.
     * @param _correctAnswer The correct answer (unhashed string).
     */
    function addQuestion(string memory _questionText, string memory _correctAnswer) public onlyOwner {
        totalQuestions++;
        questions[totalQuestions] = Question({
            questionText: _questionText,
            correctAnswerHash: keccak256(abi.encodePacked(_correctAnswer)),
            exists: true
        });

        emit QuestionAdded(totalQuestions, _questionText);
    }

    /**
     * @dev Submit an answer for a question.
     * @param _questionId The ID of the question.
     * @param _answer The user's answer (plain text).
     */
    function submitAnswer(uint256 _questionId, string memory _answer) public {
        require(questions[_questionId].exists, "Question does not exist");

        bool isCorrect = keccak256(abi.encodePacked(_answer)) == questions[_questionId].correctAnswerHash;

        if (isCorrect) {
            hasAnsweredCorrectly[msg.sender][_questionId] = true;
        }

        emit AnswerSubmitted(msg.sender, _questionId, isCorrect);
    }

    /**
     * @dev Verify if a user got a question correct.
     */
    function checkAnswer(address _user, uint256 _questionId) public view returns (bool) {
        return hasAnsweredCorrectly[_user][_questionId];
    }
}
