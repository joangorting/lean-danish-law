import DkLaw.Basic

namespace DkLaw.D.B20130047605
open DkLaw

def law : Law :=
  ⟨"B20130047605", "/eli/lta/2013/476", "BEKH",
   "Bekendtgørelse om regnskabsaflæggelse og revision for lotterimidler m.v. fordelt af ministeren for forskning, innovation og videregående uddannelser til forskningsformål", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 3", "5", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130047605
