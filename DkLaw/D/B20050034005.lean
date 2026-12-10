import DkLaw.Basic

namespace DkLaw.D.B20050034005
open DkLaw

def law : Law :=
  ⟨"B20050034005", "/eli/lta/2005/340", "BEKH",
   "Bekendtgørelse om anerkendte arbejdsløshedskassers betalingsforvaltning efter §§ 1-7 i lov om offentlige betalinger m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 0⟩, ⟨"§ 1, stk. 1", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 7", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20050034005
