import DkLaw.Basic

namespace DkLaw.D.B20220084305
open DkLaw

def law : Law :=
  ⟨"B20220084305", "/eli/lta/2022/843", "BEKH",
   "Bekendtgørelse om en ordning for borgerforslag med henblik på behandling i Folketinget", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 6, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "11", 2⟩, ⟨"§ 3", "16", 0⟩, ⟨"§ 6, stk. 2", "4", 2⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 9, stk. 2", "9", 3⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 11, stk. 3", "15", 0⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "11", 2⟩, ⟨"§ 16, stk. 4", "4", 2⟩, ⟨"§ 16, stk. 4", "5", 0⟩, ⟨"§ 16, stk. 4", "6", 0⟩, ⟨"§ 16, stk. 4", "7", 0⟩, ⟨"§ 16, stk. 4", "9", 2⟩, ⟨"§ 16, stk. 4", "9", 3⟩, ⟨"§ 16, stk. 4", "9", 4⟩, ⟨"§ 16, stk. 4", "10", 0⟩, ⟨"§ 16, stk. 4", "11", 2⟩, ⟨"§ 16, stk. 4", "11", 3⟩, ⟨"§ 16, stk. 4", "11", 4⟩, ⟨"§ 16, stk. 4", "12", 0⟩, ⟨"§ 16, stk. 4", "15", 0⟩, ⟨"§ 16, stk. 6", "16", 5⟩, ⟨"§ 18, stk. 1", "12", 0⟩, ⟨"§ 18, stk. 1", "15", 3⟩, ⟨"§ 18, stk. 1", "6", 2⟩, ⟨"§ 18, stk. 1", "9", 2⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 18, stk. 4", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220084305
