import DkLaw.Basic

namespace DkLaw.D.A20120015130
open DkLaw

def law : Law :=
  ⟨"A20120015130", "/eli/lta/2012/151", "LOVH",
   "Lov om kvalitets- og sikkerhedskrav ved håndtering af menneskelige organer til transplantation", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "4", 0⟩, ⟨"§ 7, stk. 2", "4", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "8", 1⟩, ⟨"§ 12, stk. 1", "8", 2⟩, ⟨"§ 12, stk. 1", "9", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 2", "6", 1⟩, ⟨"§ 13, stk. 2", "9", 2⟩, ⟨"§ 13, stk. 2", "10", 1⟩, ⟨"§ 13, stk. 2", "10", 2⟩, ⟨"§ 15, stk. 1", "7", 0⟩, ⟨"§ 15, stk. 1", "8", 1⟩, ⟨"§ 15, stk. 1", "8", 2⟩, ⟨"§ 15, stk. 1", "10", 1⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 16, stk. 2", "17", 0⟩, ⟨"§ 17", "54", 0⟩, ⟨"§ 17", "17", 1⟩, ⟨"§ 18", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 17", "§ 54", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20120015130
