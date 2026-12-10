import DkLaw.Basic

namespace DkLaw.D.B20140104205
open DkLaw

def law : Law :=
  ⟨"B20140104205", "/eli/lta/2014/1042", "BEKH",
   "Bekendtgørelse om dokumentation for energiindholdet i gas, som er fremstillet på basis af biomasse, hvoraf der skal betales afgift efter lov om afgift af naturgas og bygas m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 6, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 1", "3", 2⟩, ⟨"§ 10, stk. 1", "8", 1⟩, ⟨"§ 10, stk. 1", "8", 2⟩, ⟨"§ 10, stk. 1", "8", 3⟩, ⟨"§ 10, stk. 1", "8", 4⟩, ⟨"§ 10, stk. 1", "8", 5⟩, ⟨"§ 10, stk. 1", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140104205
