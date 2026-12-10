import DkLaw.Basic

namespace DkLaw.D.A19870028930
open DkLaw

def law : Law :=
  ⟨"A19870028930", "/eli/lta/1987/289", "LOVH",
   "Lov om forlængelse af overenskomster mellem Falcks Redningskorps A/S og henholdsvis Specialarbejderforbundet i Danmark og Chaufførernes Fagforening i København (* 1)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 8, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 8", "2", 0⟩, ⟨"§ 6, stk. 8", "6", 0⟩, ⟨"§ 6, stk. 8", "7", 0⟩, ⟨"§ 6, stk. 2", "8", 0⟩, ⟨"§ 6, stk. 6", "9", 0⟩, ⟨"§ 6, stk. 6", "5", 2⟩, ⟨"§ 6, stk. 6", "5", 3⟩, ⟨"§ 6, stk. 7", "2", 0⟩, ⟨"§ 6, stk. 7", "6", 0⟩, ⟨"§ 6, stk. 6", "6", 0⟩, ⟨"§ 6, stk. 6", "4", 4⟩, ⟨"§ 6, stk. 6", "12", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 6, stk. 8", "§ 7", "missing_para"⟩, ⟨"§ 6, stk. 2", "§ 8", "missing_para"⟩, ⟨"§ 6, stk. 6", "§ 9", "missing_para"⟩, ⟨"§ 6, stk. 6", "§ 5, stk. 2", "stk_out_of_range"⟩, ⟨"§ 6, stk. 6", "§ 5, stk. 3", "stk_out_of_range"⟩, ⟨"§ 6, stk. 6", "§ 4, stk. 4", "stk_out_of_range"⟩, ⟨"§ 6, stk. 6", "§ 12", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19870028930
