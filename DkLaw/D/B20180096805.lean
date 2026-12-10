import DkLaw.Basic

namespace DkLaw.D.B20180096805
open DkLaw

def law : Law :=
  ⟨"B20180096805", "/eli/lta/2018/968", "BEKH",
   "Bekendtgørelse om pædagogiske mål og indhold i seks læreplanstemaer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 1, stk. 3", "5", 0⟩, ⟨"§ 1, stk. 3", "7", 0⟩, ⟨"§ 1, stk. 3", "9", 0⟩, ⟨"§ 1, stk. 3", "11", 0⟩, ⟨"§ 1, stk. 3", "13", 0⟩, ⟨"§ 1, stk. 4", "3", 0⟩, ⟨"§ 1, stk. 4", "5", 0⟩, ⟨"§ 1, stk. 4", "7", 0⟩, ⟨"§ 1, stk. 4", "9", 0⟩, ⟨"§ 1, stk. 4", "11", 0⟩, ⟨"§ 1, stk. 4", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180096805
