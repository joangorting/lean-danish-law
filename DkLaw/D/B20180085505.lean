import DkLaw.Basic

namespace DkLaw.D.B20180085505
open DkLaw

def law : Law :=
  ⟨"B20180085505", "/eli/lta/2018/855", "BEKH",
   "Bekendtgørelse om tolkebistand efter sundhedsloven", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 7, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 5", "2", 3⟩, ⟨"§ 2, stk. 7", "2", 1⟩, ⟨"§ 2, stk. 7", "2", 2⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180085505
