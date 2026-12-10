import DkLaw.Basic

namespace DkLaw.D.B20040152205
open DkLaw

def law : Law :=
  ⟨"B20040152205", "/eli/lta/2004/1522", "BEKH",
   "Bekendtgørelse om indberetning af IVF-behandling m.v. samt Præimplantationsdiagnostik og Svangerskabsreduktion (Til landets læger)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 1", "1", 3⟩, ⟨"§ 3, stk. 2", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 2", "§ 7", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20040152205
