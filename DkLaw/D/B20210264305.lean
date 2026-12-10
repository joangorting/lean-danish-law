import DkLaw.Basic

namespace DkLaw.D.B20210264305
open DkLaw

def law : Law :=
  ⟨"B20210264305", "/eli/lta/2021/2643", "BEKH",
   "Bekendtgørelse om tilskud til udarbejdelse af EPD’er for byggevarer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "9", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 3⟩, ⟨"§ 4, stk. 2", "3", 3⟩, ⟨"§ 4, stk. 3", "9", 1⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 2", "1", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 2", "10", 2⟩, ⟨"§ 7, stk. 3", "10", 2⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "7", 2⟩, ⟨"§ 8, stk. 1", "7", 3⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 2", "4", 3⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 1", "8", 1⟩, ⟨"§ 10, stk. 1", "9", 2⟩, ⟨"§ 10, stk. 1", "10", 2⟩, ⟨"§ 10, stk. 2", "6", 1⟩, ⟨"§ 10, stk. 2", "7", 2⟩, ⟨"§ 10, stk. 2", "7", 3⟩, ⟨"§ 11, stk. 1", "11", 2⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12, stk. 1", "9", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 4", "9", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210264305
