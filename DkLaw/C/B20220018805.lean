import DkLaw.Basic
import DkLaw.D.A20130060930
import DkLaw.D.A20230109129

namespace DkLaw.C.B20220018805
open DkLaw

def extRefs_A20130060930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20130060930", "14 b", 3⟩]
def expectedExtFaults_A20130060930_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20130060930 § 14 b", "missing_para"⟩]
theorem ext_verified_A20130060930_0 : checkExtParaRefsTo DkLaw.D.A20130060930.law extRefs_A20130060930_0 = expectedExtFaults_A20130060930_0 := by decide +kernel

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 1", "A20230109129", "37 b", 0⟩, ⟨"§ 1", "A20230109129", "14 b", 0⟩, ⟨"§ 2", "A20230109129", "37 a", 0⟩, ⟨"§ 2", "A20230109129", "14 a", 0⟩, ⟨"§ 3, stk. 1", "A20230109129", "37 a", 0⟩, ⟨"§ 3, stk. 1", "A20230109129", "14 a", 0⟩, ⟨"§ 3, stk. 3", "A20230109129", "37 a", 0⟩, ⟨"§ 3, stk. 3", "A20230109129", "14 a", 0⟩, ⟨"§ 7, stk. 3", "A20230109129", "37 a", 0⟩, ⟨"§ 7, stk. 3", "A20230109129", "14 a", 0⟩, ⟨"§ 8, stk. 1", "A20230109129", "37 a", 0⟩, ⟨"§ 8, stk. 1", "A20230109129", "14 a", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "37 b", 3⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := [⟨"§ 1", "A20230109129 § 14 b", "missing_para"⟩, ⟨"§ 2", "A20230109129 § 14 a", "missing_para"⟩, ⟨"§ 3, stk. 1", "A20230109129 § 14 a", "missing_para"⟩, ⟨"§ 3, stk. 3", "A20230109129 § 14 a", "missing_para"⟩, ⟨"§ 7, stk. 3", "A20230109129 § 14 a", "missing_para"⟩, ⟨"§ 8, stk. 1", "A20230109129 § 14 a", "missing_para"⟩]
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

end DkLaw.C.B20220018805
