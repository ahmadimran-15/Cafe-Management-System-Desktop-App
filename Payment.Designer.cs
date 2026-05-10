namespace restaurantSystem
{
    partial class Payment
    {
        /// <summary>
        /// Required designer variable.
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        /// Clean up any resources being used.
        /// </summary>
        /// <param name="disposing">true if managed resources should be disposed; otherwise, false.</param>
        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Windows Form Designer generated code

        /// <summary>
        /// Required method for Designer support - do not modify
        /// the contents of this method with the code editor.
        /// </summary>
        private void InitializeComponent()
        {
            this.back_btn = new System.Windows.Forms.Button();
            this.payment_table = new System.Windows.Forms.DataGridView();
            this.p_remove = new System.Windows.Forms.Button();
            this.p_add = new System.Windows.Forms.Button();
            this.btnExit = new System.Windows.Forms.Button();
            ((System.ComponentModel.ISupportInitialize)(this.payment_table)).BeginInit();
            this.SuspendLayout();
            // 
            // back_btn
            // 
            this.back_btn.Location = new System.Drawing.Point(80, 712);
            this.back_btn.Margin = new System.Windows.Forms.Padding(4, 5, 4, 5);
            this.back_btn.Name = "back_btn";
            this.back_btn.Size = new System.Drawing.Size(112, 35);
            this.back_btn.TabIndex = 1;
            this.back_btn.Text = "Back";
            this.back_btn.UseVisualStyleBackColor = true;
            this.back_btn.Click += new System.EventHandler(this.back_btn_Click);
            // 
            // payment_table
            // 
            this.payment_table.AllowUserToAddRows = false;
            this.payment_table.AllowUserToDeleteRows = false;
            this.payment_table.AllowUserToResizeColumns = false;
            this.payment_table.AllowUserToResizeRows = false;
            this.payment_table.AutoSizeColumnsMode = System.Windows.Forms.DataGridViewAutoSizeColumnsMode.Fill;
            this.payment_table.AutoSizeRowsMode = System.Windows.Forms.DataGridViewAutoSizeRowsMode.AllCells;
            this.payment_table.BackgroundColor = System.Drawing.Color.White;
            this.payment_table.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            this.payment_table.GridColor = System.Drawing.Color.Black;
            this.payment_table.Location = new System.Drawing.Point(118, 69);
            this.payment_table.Margin = new System.Windows.Forms.Padding(4, 5, 4, 5);
            this.payment_table.Name = "payment_table";
            this.payment_table.RowHeadersWidth = 62;
            this.payment_table.Size = new System.Drawing.Size(1060, 558);
            this.payment_table.TabIndex = 2;
            this.payment_table.CellContentClick += new System.Windows.Forms.DataGridViewCellEventHandler(this.payment_table_CellContentClick);
            // 
            // p_remove
            // 
            this.p_remove.Location = new System.Drawing.Point(996, 726);
            this.p_remove.Margin = new System.Windows.Forms.Padding(4, 5, 4, 5);
            this.p_remove.Name = "p_remove";
            this.p_remove.Size = new System.Drawing.Size(112, 35);
            this.p_remove.TabIndex = 4;
            this.p_remove.Text = "Remove";
            this.p_remove.UseVisualStyleBackColor = true;
            this.p_remove.Click += new System.EventHandler(this.p_remove_Click);
            // 
            // p_add
            // 
            this.p_add.Location = new System.Drawing.Point(792, 726);
            this.p_add.Margin = new System.Windows.Forms.Padding(4, 5, 4, 5);
            this.p_add.Name = "p_add";
            this.p_add.Size = new System.Drawing.Size(112, 35);
            this.p_add.TabIndex = 5;
            this.p_add.Text = "Add";
            this.p_add.UseVisualStyleBackColor = true;
            this.p_add.Click += new System.EventHandler(this.p_add_Click);
            // 
            // btnExit
            // 
            this.btnExit.BackColor = System.Drawing.SystemColors.ActiveCaptionText;
            this.btnExit.Font = new System.Drawing.Font("Microsoft Sans Serif", 18F, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
            this.btnExit.ForeColor = System.Drawing.Color.Red;
            this.btnExit.Location = new System.Drawing.Point(23, 32);
            this.btnExit.Name = "btnExit";
            this.btnExit.Size = new System.Drawing.Size(56, 63);
            this.btnExit.TabIndex = 17;
            this.btnExit.Text = "X";
            this.btnExit.UseVisualStyleBackColor = false;
            this.btnExit.Click += new System.EventHandler(this.btnExit_Click);
            // 
            // Payment
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(9F, 20F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.BackgroundImage = global::restaurantSystem.Properties.Resources.a;
            this.BackgroundImageLayout = System.Windows.Forms.ImageLayout.Zoom;
            this.ClientSize = new System.Drawing.Size(1221, 855);
            this.Controls.Add(this.btnExit);
            this.Controls.Add(this.p_add);
            this.Controls.Add(this.p_remove);
            this.Controls.Add(this.payment_table);
            this.Controls.Add(this.back_btn);
            this.DoubleBuffered = true;
            this.FormBorderStyle = System.Windows.Forms.FormBorderStyle.FixedDialog;
            this.Margin = new System.Windows.Forms.Padding(4, 5, 4, 5);
            this.Name = "Payment";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "Payment";
            this.Load += new System.EventHandler(this.Payment_Load);
            ((System.ComponentModel.ISupportInitialize)(this.payment_table)).EndInit();
            this.ResumeLayout(false);

        }

        #endregion

        private System.Windows.Forms.Button back_btn;
        private System.Windows.Forms.DataGridView payment_table;
        private System.Windows.Forms.Button p_remove;
        private System.Windows.Forms.Button p_add;
        private System.Windows.Forms.Button btnExit;
    }
}