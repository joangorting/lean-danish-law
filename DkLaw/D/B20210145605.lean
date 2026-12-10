import DkLaw.Basic

namespace DkLaw.D.B20210145605
open DkLaw

def law : Law :=
  ⟨"B20210145605", "/eli/lta/2021/1456", "BEKH",
   "Bekendtgørelse om opdræt af muslinger og østers i vandsøjlen", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 8, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 6", "2", 1⟩, ⟨"§ 2, stk. 6", "6", 3⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 15, stk. 1", "2", 1⟩, ⟨"§ 15, stk. 1", "3", 1⟩, ⟨"§ 15, stk. 1", "5", 1⟩, ⟨"§ 15, stk. 1", "7", 1⟩, ⟨"§ 15, stk. 1", "7", 2⟩, ⟨"§ 15, stk. 1", "7", 3⟩, ⟨"§ 15, stk. 1", "7", 4⟩, ⟨"§ 15, stk. 1", "7", 5⟩, ⟨"§ 15, stk. 1", "8", 2⟩, ⟨"§ 15, stk. 1", "8", 3⟩, ⟨"§ 15, stk. 1", "8", 4⟩, ⟨"§ 15, stk. 1", "8", 5⟩, ⟨"§ 15, stk. 1", "8", 6⟩, ⟨"§ 15, stk. 1", "8", 7⟩, ⟨"§ 15, stk. 1", "8", 8⟩, ⟨"§ 15, stk. 1", "9", 1⟩, ⟨"§ 15, stk. 1", "11", 1⟩, ⟨"§ 15, stk. 1", "12", 1⟩, ⟨"§ 15, stk. 1", "12", 2⟩, ⟨"§ 15, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 1", "2", 0⟩, ⟨"§ 15, stk. 1", "3", 0⟩, ⟨"§ 15, stk. 1", "5", 0⟩, ⟨"§ 15, stk. 1", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210145605
