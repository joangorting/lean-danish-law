import DkLaw.Basic

namespace DkLaw.D.B20170013205
open DkLaw

def law : Law :=
  ⟨"B20170013205", "/eli/lta/2017/132", "BEKH",
   "Bekendtgørelse om gebyr for indbringelse af klager for Miljø- og Fødevareklagenævnet mv.", "",
   (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 6, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "18", 1⟩, ⟨"§ 2, stk. 1", "18", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 5", "2", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 3", "§ 18", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 18", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170013205
