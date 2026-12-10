import DkLaw.Basic

namespace DkLaw.D.B20140058905
open DkLaw

def law : Law :=
  ⟨"B20140058905", "/eli/lta/2014/589", "BEKH",
   "Bekendtgørelse for Færøerne om forholdsregler mod smitsomme sygdomme i skoler og daginstitutioner for børn og unge", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 6", "7", 0⟩, ⟨"§ 6", "10", 0⟩, ⟨"§ 8, stk. 1", "7", 1⟩, ⟨"§ 9, stk. 1", "8", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140058905
