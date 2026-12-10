import DkLaw.Basic

namespace DkLaw.D.B20260063705
open DkLaw

def law : Law :=
  ⟨"B20260063705", "/eli/lta/2026/637", "BEKH",
   "Bekendtgørelse om bygge- og anlægsprojekter til etablering af nødfærgedrift over Storebælt med tilhørende vej- og havnefaciliteter m.m. og arbejder på den faste forbindelse over Storebælt", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "33", 3⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 7", "1", 1⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 9", "1", 1⟩, ⟨"§ 10", "1", 0⟩, ⟨"§ 11, stk. 1", "1", 1⟩, ⟨"§ 11, stk. 2", "1", 0⟩, ⟨"§ 12", "1", 1⟩, ⟨"§ 13, stk. 1", "1", 1⟩, ⟨"§ 13, stk. 2", "1", 1⟩, ⟨"§ 14, stk. 1", "1", 1⟩, ⟨"§ 14, stk. 2", "1", 0⟩, ⟨"§ 15", "1", 0⟩, ⟨"§ 16, stk. 1", "1", 0⟩, ⟨"§ 16, stk. 2", "1", 0⟩, ⟨"§ 17, stk. 1", "1", 0⟩, ⟨"§ 17, stk. 2", "1", 0⟩, ⟨"§ 17, stk. 3", "2", 0⟩, ⟨"§ 17, stk. 3", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 33", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260063705
