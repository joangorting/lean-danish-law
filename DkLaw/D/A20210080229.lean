import DkLaw.Basic

namespace DkLaw.D.A20210080229
open DkLaw

def law : Law :=
  ⟨"A20210080229", "/eli/lta/2021/802", "LBKH",
   "Bekendtgørelse af lov om standarder for transmission af tv-signaler og interoperabilitet for digital jordbaseret radiotransmission m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "2 a" ⟨"active", 3, []⟩ .leaf)) "2 b" ⟨"active", 2, []⟩ (.node (.node .leaf "2 c" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "3 a" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 3, []⟩ .leaf) "5 a" ⟨"active", 3, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 3", "1", 0⟩, ⟨"§ 5, stk. 1", "2", 2⟩, ⟨"§ 5, stk. 1", "2", 3⟩, ⟨"§ 5, stk. 1", "2", 4⟩, ⟨"§ 5, stk. 1", "2", 5⟩, ⟨"§ 5 a, stk. 3", "2 a", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210080229
