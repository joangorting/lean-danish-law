import DkLaw.Basic

namespace DkLaw.D.B20130157305
open DkLaw

def law : Law :=
  ⟨"B20130157305", "/eli/lta/2013/1573", "BEKH",
   "Bekendtgørelse om administrationsafgift m.v. for apoteker, sygehusapoteker og private sygehusapoteker", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "3", 2⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "3", 2⟩, ⟨"§ 5, stk. 2", "2", 0⟩, ⟨"§ 5, stk. 2", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130157305
