import DkLaw.Basic

namespace DkLaw.D.B20190067305
open DkLaw

def law : Law :=
  ⟨"B20190067305", "/eli/lta/2019/673", "BEKH",
   "Bekendtgørelse om certificeringsordning for transportable konstruktioner", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 3, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 12, stk. 2", "10", 0⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "13", 1⟩, ⟨"§ 15, stk. 2", "1", 0⟩, ⟨"§ 19, stk. 1", "13", 0⟩, ⟨"§ 19, stk. 2", "13", 1⟩, ⟨"§ 19, stk. 2", "14", 2⟩, ⟨"§ 26, stk. 1", "22", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190067305
