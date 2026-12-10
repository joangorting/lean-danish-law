import DkLaw.Basic

namespace DkLaw.D.B20150134305
open DkLaw

def law : Law :=
  ⟨"B20150134305", "/eli/lta/2015/1343", "BEKH",
   "Bekendtgørelse om anvendelse af personlige værnemidler i forbindelse med offshore olie- og gasaktiviteter m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "7", 0⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 4", "10", 0⟩, ⟨"§ 19, stk. 1", "3", 0⟩, ⟨"§ 19, stk. 1", "10", 0⟩, ⟨"§ 19, stk. 1", "11", 1⟩, ⟨"§ 19, stk. 1", "11", 2⟩, ⟨"§ 19, stk. 1", "11", 3⟩, ⟨"§ 19, stk. 1", "12", 0⟩, ⟨"§ 19, stk. 1", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150134305
