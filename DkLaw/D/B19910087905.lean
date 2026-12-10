import DkLaw.Basic

namespace DkLaw.D.B19910087905
open DkLaw

def law : Law :=
  ⟨"B19910087905", "/eli/lta/1991/879", "BEKH",
   "Bekendtgørelse om apotekernes varelageropgørelse", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "4", 2⟩, ⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 1", "3", 3⟩, ⟨"§ 3, stk. 1", "3", 4⟩, ⟨"§ 3, stk. 1", "3", 5⟩, ⟨"§ 3, stk. 1", "3", 6⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 4, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19910087905
