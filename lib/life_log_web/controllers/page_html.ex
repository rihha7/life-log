defmodule LifeLogWeb.PageHTML do
  @moduledoc """
  This module contains pages rendered by PageController.

  See the `page_html` directory for all templates available.
  """
  use LifeLogWeb, :html

  embed_templates "page_html/*"

  def life_log_logo(assigns) do
    ~H"""
    <p class="uppercase font-black tracking-wider opacity-50 font-space-grotesk text-sm mx-auto -mb-px pl-2">chart your</p>
    <h1 class="pl-0.5 select-none text-6xl font-silkscreen [text-shadow:2.4px_0_0_white,-2.4px_0_0_white,0_2.4px_0_white,0_-2.4px_0_white,2.4px_2.4px_0_white,-2.4px_2.4px_0_white,2.4px_-2.4px_0_white,-2.4px_-2.4px_0_white,3.7px_0_0_#1e1a4d,-3.7px_0_0_#1e1a4d,0_3.7px_0_#1e1a4d,0_-3.7px_0_#1e1a4d,3.7px_3.7px_0_#1e1a4d,-3.7px_3.7px_0_#1e1a4d,3.7px_-3.7px_0_#1e1a4d,-3.7px_-3.7px_0_#1e1a4d] [-webkit-text-stroke:2px_#1e1a4d] flex items-center gap-x-3">life<span class="text-[1.5rem] text-shadow-none font-black [-webkit-text-stroke-width:0.1px] mt-2.5"><.hourglass_icon /></span>log</h1>
    """
  end

  def life_log_overview(assigns) do
    ~H"""
    <div class="absolute hidden flex-col border-[1.5px] p-3 w-130 text-[0.8rem] mt-3 top-full shadow-[3px_3px_#1e1a4d] left-1/2 -translate-x-1/2 cursor-default
      after:border-l-8 after:border-r-8 after:border-b-8 after:absolute after:top-0 after:w-0 after:h-0 after:border-b-indigo-950 after:border-l-transparent after:border-r-transparent after:left-1/2 after:translate-x-1/2 after:-ml-4 after:-mt-2
      before:w-20 before:h-4.75 before:bg-transparent before:absolute before:bottom-full before:mt-6 before:left-1/2 before:-translate-x-1/2">
      <p class="text-center font-poppins"><span class="font-silkscreen [-webkit-text-stroke:0.2px_black] block mb-1 ml-2 select-none">accountable productivity</span>Set and prioritise goals as you log your daily progress across routines, workouts, projects, studies, and more.<br/>Experimentation, creativity, and small ventures are highly encouraged.<br/>Dream a new dream, set the next small target, and take it one step at a time.</p>
    </div>
    """
  end


  def username_component(assigns) do
    ~H"""
    <div class="space-y-1">
      <p class="select-none font-jetbrains text-xs uppercase tracking-widest font-extrabold opacity-60 ml-2">username / email</p>
      <input name="user" type="text" class="bg-white hover:outline-[1.5px] hover:outline-indigo-950/50 focus:outline-2 focus:outline-indigo-950/70 font-poppins rounded-xs px-2.25 pt-1.25 pb-1 text-lg font-light" size="40" minlength="4" maxlength="254" />
    </div>
    """
  end

  def password_component(assigns) do
    ~H"""
    <div class="space-y-1 relative mb-3">
      <p class="select-none font-jetbrains text-xs uppercase tracking-widest font-extrabold opacity-60 ml-2">password</p>
      <input name="password" type="password" class="bg-white hover:outline-[1.5px] hover:outline-indigo-950/50 focus:outline-2 focus:outline-indigo-950/70 font-poppins rounded-xs px-2 pt-1 pb-0.75 text-lg font-light" size="40" minlength="8" maxlength="64" />
      <div class="flex absolute top-1/2 right-2">
        <.toggle_visibility_icons /> 
      </div>
    </div>
    """
  end



  attr :type, :string, default: "error"

  def submit_btn(assigns) do
    ~H"""
    <button id={"#{@type}-btn"} class="font-poppins font-semibold text-white bg-indigo-950/70 pointer-events-none py-1.25 rounded-sm mt-1 cursor-default relative
      after:opacity-0 before:opacity-0 duration-300 transition-opacity
      after:content-['invalid_username/email/password'] after:font-bold after:tracking-wide after:absolute after:font-jetbrains after:top-full after:text-indigo-950 after:text-xs after:uppercase after:left-1/2 after:-translate-x-1/2 after:whitespace-nowrap after:pointer-events-none after:mt-2 after:pt-0.75 after:px-2 after:pb-0.5 after:rounded-xs after:bg-white after:border-[1.5px] after:border-gray-800
      before:w-0 before:h-0 before:absolute before:top-full before:border-l-7 before:border-r-7 before:border-b-7 before:border-l-transparent before:border-r-transparent before:border-b-gray-800 before:mt-0.75 before:left-1/2 before:pointer-events-none before:-translate-x-1/2"><%= String.split(@type, "-") |> Enum.join(" ") %></button>
    """
  end
end
