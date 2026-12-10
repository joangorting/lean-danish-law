import DkLaw.Basic
import DkLaw.D.A19920096330
import DkLaw.D.A20260079329
import DkLaw.D.A20260095329

namespace DkLaw.C.B20200145705
open DkLaw

def extRefs_A19920096330_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A19920096330", "2", 3⟩]
def expectedExtFaults_A19920096330_0 : List ParaFault := []
theorem ext_verified_A19920096330_0 : checkExtParaRefsTo DkLaw.D.A19920096330.law extRefs_A19920096330_0 = expectedExtFaults_A19920096330_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 34, stk. 1", "A20260079329", "22", 2⟩, ⟨"§ 34, stk. 1", "A20260079329", "34", 0⟩, ⟨"§ 34, stk. 3", "A20260079329", "22", 2⟩, ⟨"§ 34, stk. 3", "A20260079329", "34", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 34, stk. 1", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 34, stk. 1", "A20260079329 § 34", "repealed_para"⟩, ⟨"§ 34, stk. 3", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 34, stk. 3", "A20260079329 § 34", "repealed_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20260095329", "1", 0⟩, ⟨"§ 4, stk. 1", "A20260095329", "2", 1⟩, ⟨"§ 5, stk. 1", "A20260095329", "2", 1⟩, ⟨"§ 5, stk. 4", "A20260095329", "2", 1⟩, ⟨"§ 6", "A20260095329", "2", 1⟩, ⟨"§ 7", "A20260095329", "2", 1⟩, ⟨"§ 8, stk. 1", "A20260095329", "2", 1⟩, ⟨"§ 8, stk. 2", "A20260095329", "2", 2⟩, ⟨"§ 9", "A20260095329", "2", 2⟩, ⟨"§ 10, stk. 1", "A20260095329", "2", 1⟩, ⟨"§ 10, stk. 1", "A20260095329", "2", 2⟩, ⟨"§ 11", "A20260095329", "2", 1⟩, ⟨"§ 11", "A20260095329", "2", 2⟩, ⟨"§ 12, stk. 1", "A20260095329", "2", 1⟩, ⟨"§ 12, stk. 1", "A20260095329", "2", 2⟩, ⟨"§ 13, stk. 1", "A20260095329", "2", 1⟩, ⟨"§ 13, stk. 1", "A20260095329", "2", 2⟩, ⟨"§ 14, stk. 1", "A20260095329", "2", 1⟩, ⟨"§ 14, stk. 1", "A20260095329", "2", 2⟩, ⟨"§ 15", "A20260095329", "2", 1⟩, ⟨"§ 15", "A20260095329", "2", 2⟩, ⟨"§ 21", "A20260095329", "14", 1⟩, ⟨"§ 31, stk. 2", "A20260095329", "26", 1⟩, ⟨"§ 32, stk. 2", "A20260095329", "46 a", 0⟩, ⟨"§ 32, stk. 2", "A20260095329", "33 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260095329", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20260095329", "2", 5⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20200145705
