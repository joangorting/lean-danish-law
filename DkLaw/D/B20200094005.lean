import DkLaw.Basic

namespace DkLaw.D.B20200094005
open DkLaw

def law : Law :=
  ⟨"B20200094005", "/eli/lta/2020/940", "BEKH",
   "Bekendtgørelse om støj fra Flyvestation Skrydstrup", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 5, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 10, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "13", 3⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 4", "3", 1⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 2", "3", 1⟩, ⟨"§ 5, stk. 4", "3", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 6, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 4", "3", 1⟩, ⟨"§ 7", "4", 1⟩, ⟨"§ 7", "5", 1⟩, ⟨"§ 7", "6", 1⟩, ⟨"§ 8, stk. 1", "3", 2⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 1", "11", 0⟩, ⟨"§ 8, stk. 2", "4", 1⟩, ⟨"§ 8, stk. 2", "5", 1⟩, ⟨"§ 8, stk. 3", "3", 2⟩, ⟨"§ 8, stk. 3", "9", 0⟩, ⟨"§ 8, stk. 3", "11", 0⟩, ⟨"§ 8, stk. 4", "9", 0⟩, ⟨"§ 8, stk. 4", "11", 0⟩, ⟨"§ 8, stk. 5", "3", 2⟩, ⟨"§ 8, stk. 5", "9", 0⟩, ⟨"§ 8, stk. 5", "11", 0⟩, ⟨"§ 9", "8", 1⟩, ⟨"§ 9", "8", 2⟩, ⟨"§ 9", "8", 3⟩, ⟨"§ 9", "8", 4⟩, ⟨"§ 9", "8", 5⟩, ⟨"§ 10, stk. 1", "8", 1⟩, ⟨"§ 10, stk. 1", "8", 2⟩, ⟨"§ 10, stk. 1", "8", 3⟩, ⟨"§ 10, stk. 1", "8", 4⟩, ⟨"§ 10, stk. 1", "8", 5⟩, ⟨"§ 10, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 2", "8", 2⟩, ⟨"§ 10, stk. 2", "8", 3⟩, ⟨"§ 10, stk. 2", "8", 4⟩, ⟨"§ 10, stk. 2", "8", 5⟩, ⟨"§ 11, stk. 1", "8", 1⟩, ⟨"§ 11, stk. 1", "8", 2⟩, ⟨"§ 11, stk. 1", "8", 3⟩, ⟨"§ 11, stk. 1", "8", 4⟩, ⟨"§ 11, stk. 1", "8", 5⟩, ⟨"§ 11, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 2", "8", 2⟩, ⟨"§ 11, stk. 2", "8", 3⟩, ⟨"§ 11, stk. 2", "8", 4⟩, ⟨"§ 11, stk. 2", "8", 5⟩, ⟨"§ 12", "3", 3⟩, ⟨"§ 13, stk. 1", "3", 1⟩, ⟨"§ 13, stk. 3", "1", 2⟩, ⟨"§ 14", "3", 0⟩, ⟨"§ 15, stk. 1", "3", 0⟩, ⟨"§ 16", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200094005
