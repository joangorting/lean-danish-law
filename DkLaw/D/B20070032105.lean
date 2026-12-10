import DkLaw.Basic

namespace DkLaw.D.B20070032105
open DkLaw

def law : Law :=
  ⟨"B20070032105", "/eli/lta/2007/321", "BEKH",
   "Bekendtgørelse om salg af fast ejendom ved budrunde (Budbekendtgørelsen)", "Formidlingsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "24", 2⟩, ⟨"§ 1, stk. 3", "24", 3⟩, ⟨"§ 7, stk. 2", "15", 0⟩, ⟨"§ 8, stk. 1", "16", 2⟩, ⟨"§ 8, stk. 1", "16", 3⟩, ⟨"§ 10", "13", 0⟩, ⟨"§ 10", "11", 0⟩, ⟨"§ 10", "23", 0⟩, ⟨"§ 11, stk. 3", "30", 3⟩, ⟨"§ 16, stk. 1", "8", 0⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 17, stk. 1", "20", 0⟩, ⟨"§ 17, stk. 1", "22", 0⟩, ⟨"§ 17, stk. 1", "17", 2⟩, ⟨"§ 17, stk. 2", "16", 2⟩, ⟨"§ 17, stk. 2", "16", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 3", "§ 24", "missing_para"⟩, ⟨"§ 1, stk. 3", "§ 24", "missing_para"⟩, ⟨"§ 10", "§ 23", "missing_para"⟩, ⟨"§ 11, stk. 3", "§ 30", "missing_para"⟩, ⟨"§ 17, stk. 1", "§ 20", "missing_para"⟩, ⟨"§ 17, stk. 1", "§ 22", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070032105
