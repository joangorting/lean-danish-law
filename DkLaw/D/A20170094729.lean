import DkLaw.Basic

namespace DkLaw.D.A20170094729
open DkLaw

def law : Law :=
  ⟨"A20170094729", "/eli/lta/2017/947", "LBKH",
   "Bekendtgørelse af lov om kommunale borgerservicecentre og fælleskommunale callcentre", "Borgerservicecenterloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "3 a" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"repealed", 0, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 3 a, stk. 2", "3 a", 1⟩, ⟨"§ 4", "16", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4", "§ 16", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170094729
