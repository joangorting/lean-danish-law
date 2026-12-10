import DkLaw.Basic

namespace DkLaw.D.B20140060305
open DkLaw

def law : Law :=
  ⟨"B20140060305", "/eli/lta/2014/603", "BEKH",
   "Bekendtgørelse for Færøerne om afgrænsning af kliniske tandteknikeres virksomhedsområde", "",
   (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140060305
