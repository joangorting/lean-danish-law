import DkLaw.Basic

namespace DkLaw.D.B20240086005
open DkLaw

def law : Law :=
  ⟨"B20240086005", "/eli/lta/2024/860", "BEKH",
   "Bekendtgørelse om betingelser for erstatning for skader, der er omfattet af lov om en terrorforsikringsordning på skadesforsikringsområdet og om skadesforsikringsselskabernes behandling af NBCR-terror", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 6, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node (.node .leaf "19" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 6, []⟩ .leaf) "22" ⟨"active", 4, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 5, []⟩ (.node (.node .leaf "25" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 7, stk. 6", "7", 1⟩, ⟨"§ 7, stk. 6", "7", 2⟩, ⟨"§ 7, stk. 6", "7", 3⟩, ⟨"§ 7, stk. 6", "7", 4⟩, ⟨"§ 7, stk. 6", "7", 5⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 6", "12", 1⟩, ⟨"§ 12, stk. 6", "12", 5⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 18, stk. 4", "21", 1⟩, ⟨"§ 19, stk. 2", "18", 0⟩, ⟨"§ 20", "21", 0⟩, ⟨"§ 21, stk. 3", "22", 0⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 24, stk. 4", "24", 1⟩, ⟨"§ 24, stk. 4", "24", 3⟩, ⟨"§ 24, stk. 5", "24", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240086005
