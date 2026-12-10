import DkLaw.Basic

namespace DkLaw.D.B20080116805
open DkLaw

def law : Law :=
  ⟨"B20080116805", "/eli/lta/2008/1168", "BEKH",
   "Bekendtgørelse om momskompensation til institutioner for erhvervsrettet uddannelse, institutioner for almengymnasiale uddannelser og almen voksenuddannelse, erhvervsakademier, professionshøjskoler m.f", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "30 a", 0⟩, ⟨"§ 1", "6", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 4", "7", 0⟩, ⟨"§ 7, stk. 2", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 30 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080116805
