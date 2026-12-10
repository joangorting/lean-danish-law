import DkLaw.Basic

namespace DkLaw.D.B20170107805
open DkLaw

def law : Law :=
  ⟨"B20170107805", "/eli/lta/2017/1078", "BEKH",
   "Bekendtgørelse om politiets behandling af oplysninger i forbindelse med tværgående informationsanalyser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 8, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "8", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 5", "6", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 5", "5", 0⟩, ⟨"§ 6, stk. 5", "4", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 2", "4", 0⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "4", 0⟩, ⟨"§ 9, stk. 5", "9", 4⟩, ⟨"§ 9, stk. 6", "4", 0⟩, ⟨"§ 9, stk. 7", "7", 0⟩, ⟨"§ 9, stk. 8", "9", 3⟩, ⟨"§ 9, stk. 8", "9", 5⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170107805
