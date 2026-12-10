import DkLaw.Basic

namespace DkLaw.D.B20190097805
open DkLaw

def law : Law :=
  ⟨"B20190097805", "/eli/lta/2019/978", "BEKH",
   "Bekendtgørelse om pointtildeling m.v. til fiskerilicensindehavere og fartøjsførere i forbindelse med alvorlige overtrædelser af reglerne i den fælles fiskeripolitik", "Pointbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 2", "1", 2⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190097805
