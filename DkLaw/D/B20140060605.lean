import DkLaw.Basic

namespace DkLaw.D.B20140060605
open DkLaw

def law : Law :=
  ⟨"B20140060605", "/eli/lta/2014/606", "BEKH",
   "Bekendtgørelse for Færøerne om afgrænsning af tandplejeres virksomhedsområde", "",
   (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 3⟩, ⟨"§ 1, stk. 6", "1", 1⟩, ⟨"§ 1, stk. 6", "1", 2⟩, ⟨"§ 1, stk. 6", "1", 3⟩, ⟨"§ 1, stk. 7", "1", 1⟩, ⟨"§ 1, stk. 7", "1", 2⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140060605
