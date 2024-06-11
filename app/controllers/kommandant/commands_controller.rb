class Kommandant::CommandsController < ApplicationController
  before_action :set_command, except: [:index, :new, :create]
  before_action :set_resource_classes, only: [:new, :edit]

  layout "kommandant/application"

  def index
    @commands = Kommandant::Command.all
  end

  def new
    @command = Kommandant::Command.new
  end

  def create
    @command = Kommandant::Command.new(command_params_with_translations)

    if @command.save
      redirect_to commands_path, notice: "Command was successfully created."
    else
      render :new
    end
  end

  def show
    if Kommandant.config.recent_commands.enabled
      current_user.recent_commands.prepend(@command.id)
    end

    render :show, layout: false
  end

  def edit
  end

  def update
    if @command.update(command_params_with_translations)
      redirect_to commands_path, notice: "Command was successfully updated."
    else
      render :edit
    end
  end

  def destroy
    @command.destroy

    redirect_to commands_path, notice: "Command was successfully destroyed."
  end

  private

  def set_command
    @command = Kommandant::Command.find(params[:id])
  end

  def set_resource_classes
    Rails.application.eager_load!
    @resource_classes = ::ApplicationRecord.descendants.sort_by(&:name)
  end

  def command_params_with_translations
    return command_params if command_params[:translations].nil?

    command_params.merge(translations: command_params[:translations].each_pair { |key, value| value.compact_blank! })
  end

  def command_params
    params.require(:command).permit(:icon, :path, :http_method, :resource_class, :redirect_path,
      :search_result_text_method, :admin_only, translations: permitted_translation_params)
  end

  def permitted_translation_params
    I18n.available_locales.map { |locale| {locale => [:name, :placeholder, :result_text]} }
  end
end
