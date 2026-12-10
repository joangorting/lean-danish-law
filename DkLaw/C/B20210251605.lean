import DkLaw.Basic
import DkLaw.D.A20200079930
import DkLaw.D.A20260002229

namespace DkLaw.C.B20210251605
open DkLaw

def extRefs_A20200079930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200079930", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20200079930", "31", 1⟩, ⟨"Indledning (hjemmel)", "A20200079930", "31", 2⟩, ⟨"Indledning (hjemmel)", "A20200079930", "32", 0⟩, ⟨"Indledning (hjemmel)", "A20200079930", "37", 6⟩]
def expectedExtFaults_A20200079930_0 : List ParaFault := []
theorem ext_verified_A20200079930_0 : checkExtParaRefsTo DkLaw.D.A20200079930.law extRefs_A20200079930_0 = expectedExtFaults_A20200079930_0 := by decide +kernel

def extRefs_A20260002229_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20260002229", "6", 1⟩, ⟨"§ 9", "A20260002229", "5", 1⟩, ⟨"§ 21", "A20260002229", "5", 1⟩, ⟨"§ 38, stk. 1", "A20260002229", "5", 1⟩, ⟨"§ 45", "A20260002229", "5", 1⟩, ⟨"§ 48, stk. 1", "A20260002229", "14", 0⟩, ⟨"§ 48, stk. 2", "A20260002229", "14", 0⟩, ⟨"§ 50, stk. 1", "A20260002229", "10", 0⟩]
def expectedExtFaults_A20260002229_0 : List ParaFault := []
theorem ext_verified_A20260002229_0 : checkExtParaRefsTo DkLaw.D.A20260002229.law extRefs_A20260002229_0 = expectedExtFaults_A20260002229_0 := by decide +kernel

end DkLaw.C.B20210251605
