import DkLaw.Basic

namespace DkLaw.D.B20220071305
open DkLaw

def law : Law :=
  ⟨"B20220071305", "/eli/lta/2022/713", "BEKH",
   "Bekendtgørelse om videnskabsetisk behandling af kliniske afprøvninger af medicinsk udstyr og undersøgelse af ydeevne af medicinsk udstyr til in vitro-diagnostik", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 5, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 7, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 4", "5", 2⟩, ⟨"§ 4, stk. 4", "10", 2⟩, ⟨"§ 4, stk. 4", "10", 3⟩, ⟨"§ 4, stk. 4", "10", 4⟩, ⟨"§ 4, stk. 5", "6", 2⟩, ⟨"§ 6, stk. 2", "8", 2⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 8, stk. 2", "4", 6⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 13, stk. 1", "14", 0⟩, ⟨"§ 13, stk. 1", "18", 0⟩, ⟨"§ 13, stk. 2", "14", 0⟩, ⟨"§ 13, stk. 2", "18", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 5", "14", 3⟩, ⟨"§ 14, stk. 6", "14", 4⟩, ⟨"§ 17", "16", 1⟩, ⟨"§ 18, stk. 2", "15", 0⟩, ⟨"§ 19, stk. 5", "19", 1⟩, ⟨"§ 19, stk. 5", "19", 2⟩, ⟨"§ 19, stk. 5", "19", 3⟩, ⟨"§ 19, stk. 5", "19", 4⟩, ⟨"§ 21, stk. 1", "19", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220071305
