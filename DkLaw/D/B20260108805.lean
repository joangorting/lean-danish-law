import DkLaw.Basic

namespace DkLaw.D.B20260108805
open DkLaw

def law : Law :=
  ⟨"B20260108805", "/eli/lta/2026/1088", "BEKH",
   "Bekendtgørelse om betaling for kontrol med gødning og jordforbedringsmidler m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "17", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 4", "§ 17", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260108805
