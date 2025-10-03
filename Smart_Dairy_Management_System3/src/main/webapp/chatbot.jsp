<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smart Dairy AI Assistant</title>
    
    <!-- Tailwind CSS for styling -->
    <script src="https://cdn.tailwindcss.com"></script>
    
    <!-- Google Fonts: Inter -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        /* Custom styles for the app */
        body {
            font-family: 'Inter', sans-serif;
        }

        /* Custom scrollbar for a cleaner look */
        #chatbox::-webkit-scrollbar {
            width: 6px;
        }
        #chatbox::-webkit-scrollbar-track {
            background: #f1f5f9;
        }
        #chatbox::-webkit-scrollbar-thumb {
            background: #cbd5e1;
            border-radius: 3px;
        }
        #chatbox::-webkit-scrollbar-thumb:hover {
            background: #94a3b8;
        }
    </style>
</head>
<body class="bg-slate-100 flex items-center justify-center min-h-screen">

    <!-- Main chat container with a card-like design -->
    <div class="w-full max-w-2xl h-[90vh] max-h-[700px] bg-white rounded-2xl shadow-2xl flex flex-col p-4 sm:p-6">

        <!-- Header Section -->
        <header class="flex items-center gap-4 pb-4 border-b border-slate-200">
            <div class="p-2 bg-green-100 rounded-full">
                <!-- SVG Icon representing a cow/dairy -->
                <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="text-green-600">
                    <path d="M18.8 3.2c.9 1.1 1.2 2.6 1.1 4.1-1.3 1-2.5 2.2-3.3 3.7-.8 1.5-1 3.2-.5 4.9C18.4 12.3 20 10 22 10c0-2.2-1.8-4-4-4-1.1 0-2.1.4-2.8 1.2Z"/>
                    <path d="M13 10.3c.2-.2.4-.4.6-.6.2-.2.4-.5.4-.8-1.5-1.9-4.2-3.2-7.5-3-2.5.2-4.5 1.4-5.5 3.1C-."7 11.2 1.5 14.8 5.3 17.8c.3.3.7.5 1.1.5h.3c.5 0 .9-.2 1.3-.6.5-.5 1.1-1.2 1.5-2.1.3-.8.4-1.7.2-2.6-.3-1.2-1-2.4-2-3.5-.8-.9-1.3-2.1-1.5-3.4-.2-1 .1-2 .8-2.8.2.3.4.6.6.9.3.5.7.8 1.1 1.1 1.7 1.2 3 3.3 2.6 5.6-.4 2.2-2.3 3.9-4.5 4.3-1.1.2-2.2 0-3.1-.5"/>
                </svg>
            </div>
            <div>
                <h1 class="text-xl font-bold text-slate-800">Smart Dairy Assistant</h1>
                <p class="text-sm text-slate-500">Your AI-powered management partner</p>
            </div>
        </header>

        <!-- Chat messages area -->
        <main id="chatbox" class="flex-1 overflow-y-auto p-4 space-y-6">
            <!-- Messages will be appended here by JavaScript -->
        </main>

        <!-- Input area -->
        <footer id="inputArea" class="flex items-center gap-3 pt-4 border-t border-slate-200">
            <input type="text" id="userInput" placeholder="Ask about herd health, milk yields, etc..." autocomplete="off"
                   class="flex-1 w-full px-4 py-3 bg-slate-100 rounded-xl border-2 border-transparent focus:outline-none focus:border-green-500 transition-colors duration-300"/>
            <button id="sendBtn" class="p-3 bg-green-500 text-white rounded-full hover:bg-green-600 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-green-500 transition-all duration-300 shadow-md hover:shadow-lg">
                <!-- Send Icon -->
                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <line x1="22" y1="2" x2="11" y2="13"></line>
                    <polygon points="22 2 15 22 11 13 2 9 22 2"></polygon>
                </svg>
            </button>
        </footer>
    </div>

<script>
    const chatbox = document.getElementById('chatbox');
    const userInput = document.getElementById('userInput');
    const sendBtn = document.getElementById('sendBtn');

    // Function to create and append message bubbles
    function appendMessage(text, sender) {
        const messageWrapper = document.createElement('div');
        const messageBubble = document.createElement('div');
        
        // Base classes for all bubbles
        messageBubble.className = 'px-4 py-3 rounded-2xl max-w-[80%] md:max-w-[70%] break-words';
        messageBubble.textContent = text;
        
        if (sender === 'user') {
            // User message styles
            messageWrapper.className = 'flex justify-end';
            messageBubble.classList.add('bg-green-500', 'text-white', 'rounded-br-lg');
        } else {
            // Bot message styles
            messageWrapper.className = 'flex justify-start';
            messageBubble.classList.add('bg-slate-200', 'text-slate-800', 'rounded-bl-lg', 'whitespace-pre-wrap');
        }
        
        messageWrapper.appendChild(messageBubble);
        chatbox.appendChild(messageWrapper);
        
        // Auto-scroll to the latest message
        chatbox.scrollTop = chatbox.scrollHeight;
    }

    // Function to handle sending the message
    async function sendMessage() {
        const msg = userInput.value.trim();
        if (!msg) return;

        appendMessage(msg, 'user');
        userInput.value = '';
        userInput.focus(); // Keep focus on the input field

        try {
            // Make the API call to the chatbot servlet
            const response = await fetch('<%=request.getContextPath()%>/chatbotQuery', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: new URLSearchParams({ message: msg })
            });

            if (!response.ok) {
                throw new Error(`Server responded with status: ${response.status}`);
            }

            const result = await response.json();
            if (result.status) {
                appendMessage(result.message, 'bot');
            } else {
                appendMessage("Error: " + (result.error || 'Unknown error occurred.'), 'bot');
            }

        } catch (err) {
            console.error("Fetch Error:", err);
            appendMessage("Sorry, I'm having trouble connecting to my brain right now. Please try again later.", 'bot');
        }
    }
    
    // Initial greeting from the bot on page load
    window.addEventListener('load', () => {
        setTimeout(() => {
            appendMessage("Welcome to the Smart Dairy Management System! How can I assist you today?", 'bot');
        }, 500); // Small delay for a better user experience
    });

    // Event listeners
    userInput.addEventListener('keydown', e => { 
        if (e.key === 'Enter') {
            e.preventDefault(); // Prevent form submission/new line
            sendMessage(); 
        }
    });
    sendBtn.addEventListener('click', sendMessage);

</script>

</body>
</html>
