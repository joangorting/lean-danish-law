import DkLaw.Basic

namespace DkLaw.D.B20190001305
open DkLaw

def law : Law :=
  ⟨"B20190001305", "/eli/lta/2019/13", "BEKH",
   "Bekendtgørelse om værdiansættelse af pensionshensættelser og pensionsordninger ved omvalg for firmapensionskasser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 9, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 2⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 1", "7", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 4, stk. 6", "4", 5⟩, ⟨"§ 4, stk. 7", "4", 1⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 9", "10", 0⟩, ⟨"§ 9", "15", 0⟩, ⟨"§ 10, stk. 1", "12", 0⟩, ⟨"§ 10, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 3", "10", 0⟩, ⟨"§ 15, stk. 3", "14", 0⟩, ⟨"§ 15, stk. 4", "10", 0⟩, ⟨"§ 15, stk. 4", "14", 0⟩, ⟨"§ 17, stk. 1", "3", 0⟩, ⟨"§ 17, stk. 1", "4", 1⟩, ⟨"§ 17, stk. 1", "4", 2⟩, ⟨"§ 17, stk. 1", "4", 3⟩, ⟨"§ 17, stk. 1", "5", 0⟩, ⟨"§ 17, stk. 1", "6", 0⟩, ⟨"§ 17, stk. 1", "8", 0⟩, ⟨"§ 17, stk. 1", "9", 0⟩, ⟨"§ 17, stk. 1", "10", 1⟩, ⟨"§ 17, stk. 1", "11", 0⟩, ⟨"§ 17, stk. 1", "14", 0⟩, ⟨"§ 17, stk. 1", "15", 2⟩, ⟨"§ 17, stk. 1", "15", 3⟩, ⟨"§ 17, stk. 1", "15", 4⟩, ⟨"§ 17, stk. 1", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190001305
