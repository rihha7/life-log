defmodule LifeLogWeb.DashboardComponents do
  use Phoenix.Component

  def dashboard_header(assigns) do
    ~H"""
    <div class="flex items-center justify-between mx-6 mt-6">
      <h1 class="text-[1.4rem] font-poppins">Good morning, <span id="username">user</span>!</h1>
      <button id="add-subject-btn" class="select-none cursor-pointer border-[1.5px] border-indigo-950 py-1 px-5 mt-0.5 rounded-full font-poppins hover:bg-indigo-950 hover:text-white ease-hover">+ set a new goal</button>
    </div>
    """
  end
end
