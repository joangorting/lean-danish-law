import DkLaw.Basic

namespace DkLaw.D.B20130157505
open DkLaw

def law : Law :=
  ⟨"B20130157505", "/eli/lta/2013/1575", "BEKH",
   "Bekendtgørelse om aktindsigt i visse interne kommunale og regionale dokumenter", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "23", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 23", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130157505
