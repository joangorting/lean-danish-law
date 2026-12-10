import DkLaw.Basic

namespace DkLaw.D.A19690018529
open DkLaw

def law : Law :=
  ⟨"A19690018529", "/eli/lta/1969/185", "LBKH",
   "Bekendtgørelse af Lov om ikrafttræden af lov om opkrævning af indkomst- og formueskat for personer m.v. (Kildeskat).", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 5, stk. 1", "80", 0⟩, ⟨"§ 5, stk. 1", "81", 0⟩, ⟨"§ 7", "84", 0⟩, ⟨"§ 7", "86", 0⟩, ⟨"§ 7", "90", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 13, stk. 1", "14", 0⟩, ⟨"§ 13, stk. 1", "16", 0⟩, ⟨"§ 13, stk. 2", "16", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 3", "20", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 1", "§ 80", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 81", "missing_para"⟩, ⟨"§ 7", "§ 84", "missing_para"⟩, ⟨"§ 7", "§ 86", "missing_para"⟩, ⟨"§ 7", "§ 90", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19690018529
