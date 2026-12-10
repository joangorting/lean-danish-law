import DkLaw.Basic

namespace DkLaw.D.B20110117105
open DkLaw

def law : Law :=
  ⟨"B20110117105", "/eli/lta/2011/1171", "BEKH",
   "Bekendtgørelse om dokumentation af omsætningens størrelse m.v. i henhold til § 5 i lov om detailsalg fra butikker m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 6, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "1", 2⟩, ⟨"§ 3, stk. 4", "1", 2⟩, ⟨"§ 3, stk. 5", "2", 1⟩, ⟨"§ 3, stk. 6", "2", 1⟩, ⟨"§ 5", "2", 1⟩, ⟨"§ 5", "2", 2⟩, ⟨"§ 5", "2", 3⟩, ⟨"§ 5", "3", 1⟩, ⟨"§ 5", "4", 2⟩, ⟨"§ 5", "4", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110117105
