import DkLaw.Basic

namespace DkLaw.D.B20260119005
open DkLaw

def law : Law :=
  ⟨"B20260119005", "/eli/lta/2026/1190", "BEKH",
   "Bekendtgørelse om Lægemiddelstyrelsens procedure for opslag af apotekerbevillinger og behandling af ansøgninger til apotekerbevillinger", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "22", 0⟩, ⟨"§ 1, stk. 2", "22", 0⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 17, stk. 2", "8", 2⟩, ⟨"§ 17, stk. 2", "9", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 22", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 22", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260119005
