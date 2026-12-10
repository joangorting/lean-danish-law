import DkLaw.Basic

namespace DkLaw.D.B20160110505
open DkLaw

def law : Law :=
  ⟨"B20160110505", "/eli/lta/2016/1105", "BEKH",
   "Bekendtgørelse om anmeldelsesordningen efter naturbeskyttelseslovens § 19 b og skovlovens § 17", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160110505
