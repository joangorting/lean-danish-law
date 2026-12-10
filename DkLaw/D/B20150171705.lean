import DkLaw.Basic

namespace DkLaw.D.B20150171705
open DkLaw

def law : Law :=
  ⟨"B20150171705", "/eli/lta/2015/1717", "BEKH",
   "Bekendtgørelse om arbejdsløshedskassernes og kommunernes efterregulering af medfinansiering af arbejdsløshedsdagpenge, midlertidig arbejdsmarkedsydelse og befordringsgodtgørelse til de forsikrede ledi", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 3", "19", 0⟩, ⟨"§ 1, stk. 3", "23", 0⟩, ⟨"§ 1, stk. 3", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 3", "§ 19", "missing_para"⟩, ⟨"§ 1, stk. 3", "§ 23", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150171705
