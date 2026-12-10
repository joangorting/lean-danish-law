import DkLaw.Basic

namespace DkLaw.D.B20140104305
open DkLaw

def law : Law :=
  ⟨"B20140104305", "/eli/lta/2014/1043", "BEKH",
   "Bekendtgørelse om dokumentation for energiindholdet i gas, som er fremstillet på basis af biomasse, hvoraf der skal betales afgift efter lov om afgift af kvælstofoxider", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140104305
