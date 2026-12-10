import DkLaw.Basic

namespace DkLaw.D.B20230093505
open DkLaw

def law : Law :=
  ⟨"B20230093505", "/eli/lta/2023/935", "BEKH",
   "Bekendtgørelse for Færøerne om behandlingen af krav fra dømte og varetægtsarrestanter om erstatning i anledning af uforskyldte indgreb under fuldbyrdelse af straf m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 4", "3", 1⟩, ⟨"§ 4", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230093505
