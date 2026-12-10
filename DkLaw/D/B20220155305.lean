import DkLaw.Basic

namespace DkLaw.D.B20220155305
open DkLaw

def law : Law :=
  ⟨"B20220155305", "/eli/lta/2022/1553", "BEKH",
   "Bekendtgørelse om tilladelse til forvaltere af alternative investeringsfonde til markedsføring til detailinvestorer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 7, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 1⟩, ⟨"§ 3, stk. 2", "5", 0⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 16, stk. 2", "3", 2⟩, ⟨"§ 17, stk. 1", "3", 1⟩, ⟨"§ 17, stk. 1", "3", 6⟩, ⟨"§ 17, stk. 1", "4", 0⟩, ⟨"§ 17, stk. 1", "6", 0⟩, ⟨"§ 17, stk. 1", "8", 0⟩, ⟨"§ 17, stk. 1", "11", 0⟩, ⟨"§ 17, stk. 1", "13", 1⟩, ⟨"§ 17, stk. 1", "13", 3⟩, ⟨"§ 17, stk. 1", "13", 4⟩, ⟨"§ 17, stk. 1", "14", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220155305
