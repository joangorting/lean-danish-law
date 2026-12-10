import DkLaw.Basic

namespace DkLaw.D.B20130100905
open DkLaw

def law : Law :=
  ⟨"B20130100905", "/eli/lta/2013/1009", "BEKH",
   "Bekendtgørelse om erstatning til fiskere for ejendele der er gået tabt ved forlis eller andet havari", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 4", "61", 3⟩, ⟨"§ 5", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4", "§ 61", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130100905
