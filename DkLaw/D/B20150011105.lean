import DkLaw.Basic

namespace DkLaw.D.B20150011105
open DkLaw

def law : Law :=
  ⟨"B20150011105", "/eli/lta/2015/111", "BEKH",
   "Bekendtgørelse om momskompensation til velgørende foreninger m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 5", "93", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5", "§ 93", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150011105
