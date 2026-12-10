import DkLaw.Basic
import DkLaw.D.A20190078029
import DkLaw.D.A20190078729
import DkLaw.D.A20210168929
import DkLaw.D.A20240039629
import DkLaw.D.A20240069129
import DkLaw.D.A20240100829

namespace DkLaw.C.B20260031005
open DkLaw

def extRefs_A20190078029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190078029", "42", 1⟩]
def expectedExtFaults_A20190078029_0 : List ParaFault := []
theorem ext_verified_A20190078029_0 : checkExtParaRefsTo DkLaw.D.A20190078029.law extRefs_A20190078029_0 = expectedExtFaults_A20190078029_0 := by decide +kernel

def extRefs_A20190078729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190078729", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20190078729", "10 a", 0⟩]
def expectedExtFaults_A20190078729_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20190078729 § 10 a", "missing_para"⟩]
theorem ext_verified_A20190078729_0 : checkExtParaRefsTo DkLaw.D.A20190078729.law extRefs_A20190078729_0 = expectedExtFaults_A20190078729_0 := by decide +kernel

def extRefs_A20210168929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210168929", "1", 0⟩]
def expectedExtFaults_A20210168929_0 : List ParaFault := []
theorem ext_verified_A20210168929_0 : checkExtParaRefsTo DkLaw.D.A20210168929.law extRefs_A20210168929_0 = expectedExtFaults_A20210168929_0 := by decide +kernel

def extRefs_A20240039629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240039629", "22", 1⟩, ⟨"Indledning (hjemmel)", "A20240039629", "22 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240039629", "27", 0⟩, ⟨"Indledning (hjemmel)", "A20240039629", "28", 0⟩, ⟨"Indledning (hjemmel)", "A20240039629", "31", 3⟩]
def expectedExtFaults_A20240039629_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240039629 § 22 a", "missing_para"⟩]
theorem ext_verified_A20240039629_0 : checkExtParaRefsTo DkLaw.D.A20240039629.law extRefs_A20240039629_0 = expectedExtFaults_A20240039629_0 := by decide +kernel

def extRefs_A20240069129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240069129", "12", 1⟩, ⟨"Indledning (hjemmel)", "A20240069129", "20 d", 0⟩]
def expectedExtFaults_A20240069129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240069129 § 20 d", "missing_para"⟩]
theorem ext_verified_A20240069129_0 : checkExtParaRefsTo DkLaw.D.A20240069129.law extRefs_A20240069129_0 = expectedExtFaults_A20240069129_0 := by decide +kernel

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240100829", "15", 1⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

end DkLaw.C.B20260031005
