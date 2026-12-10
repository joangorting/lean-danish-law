import DkLaw.Basic

namespace DkLaw.D.B20170169605
open DkLaw

def law : Law :=
  ⟨"B20170169605", "/eli/lta/2017/1696", "BEKH",
   "Bekendtgørelse om oplysning om salgspris og enhedspris for forbrugsvarer", "Prismærkningsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "7", 0⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 9", "5", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 9", "10", 0⟩, ⟨"§ 9", "12", 0⟩, ⟨"§ 9", "13", 0⟩, ⟨"§ 12", "2", 1⟩, ⟨"§ 14, stk. 3", "3", 1⟩, ⟨"§ 16", "15", 1⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 1", "3", 1⟩, ⟨"§ 18, stk. 1", "3", 3⟩, ⟨"§ 18, stk. 1", "5", 0⟩, ⟨"§ 18, stk. 1", "7", 0⟩, ⟨"§ 18, stk. 1", "9", 0⟩, ⟨"§ 18, stk. 1", "10", 0⟩, ⟨"§ 18, stk. 1", "11", 0⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 19, stk. 2", "13", 1⟩, ⟨"§ 19, stk. 2", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170169605
