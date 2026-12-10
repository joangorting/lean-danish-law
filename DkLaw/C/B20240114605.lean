import DkLaw.Basic
import DkLaw.D.A20200079930
import DkLaw.D.A20260002229

namespace DkLaw.C.B20240114605
open DkLaw

def extRefs_A20200079930_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20200079930", "13", 0⟩, ⟨"§ 8, stk. 1", "A20200079930", "21", 0⟩, ⟨"Indledning (hjemmel)", "A20200079930", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20200079930", "27", 3⟩, ⟨"Indledning (hjemmel)", "A20200079930", "28", 3⟩, ⟨"Indledning (hjemmel)", "A20200079930", "31", 1⟩, ⟨"Indledning (hjemmel)", "A20200079930", "31", 2⟩, ⟨"Indledning (hjemmel)", "A20200079930", "37", 3⟩, ⟨"Indledning (hjemmel)", "A20200079930", "37", 4⟩]
def expectedExtFaults_A20200079930_0 : List ParaFault := []
theorem ext_verified_A20200079930_0 : checkExtParaRefsTo DkLaw.D.A20200079930.law extRefs_A20200079930_0 = expectedExtFaults_A20200079930_0 := by decide +kernel

def extRefs_A20260002229_0 : List ExtParaRef := [⟨"§ 7", "A20260002229", "27", 2⟩]
def expectedExtFaults_A20260002229_0 : List ParaFault := []
theorem ext_verified_A20260002229_0 : checkExtParaRefsTo DkLaw.D.A20260002229.law extRefs_A20260002229_0 = expectedExtFaults_A20260002229_0 := by decide +kernel

end DkLaw.C.B20240114605
