import DkLaw.Basic
import DkLaw.D.A20190077929
import DkLaw.D.A20190078029
import DkLaw.D.A20260044029
import DkLaw.D.A20260047029
import DkLaw.D.A20260070029

namespace DkLaw.C.B20170093205
open DkLaw

def extRefs_A20190077929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190077929", "31", 2⟩, ⟨"Indledning (hjemmel)", "A20190077929", "36", 4⟩]
def expectedExtFaults_A20190077929_0 : List ParaFault := []
theorem ext_verified_A20190077929_0 : checkExtParaRefsTo DkLaw.D.A20190077929.law extRefs_A20190077929_0 = expectedExtFaults_A20190077929_0 := by decide +kernel

def extRefs_A20190078029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190078029", "28", 2⟩, ⟨"Indledning (hjemmel)", "A20190078029", "32", 4⟩]
def expectedExtFaults_A20190078029_0 : List ParaFault := []
theorem ext_verified_A20190078029_0 : checkExtParaRefsTo DkLaw.D.A20190078029.law extRefs_A20190078029_0 = expectedExtFaults_A20190078029_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044029", "24", 0⟩, ⟨"Indledning (hjemmel)", "A20260044029", "26", 4⟩, ⟨"Indledning (hjemmel)", "A20260044029", "26", 5⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

def extRefs_A20260047029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260047029", "12 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260047029", "39", 1⟩]
def expectedExtFaults_A20260047029_0 : List ParaFault := []
theorem ext_verified_A20260047029_0 : checkExtParaRefsTo DkLaw.D.A20260047029.law extRefs_A20260047029_0 = expectedExtFaults_A20260047029_0 := by decide +kernel

def extRefs_A20260070029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260070029", "22 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260070029", "24", 1⟩]
def expectedExtFaults_A20260070029_0 : List ParaFault := []
theorem ext_verified_A20260070029_0 : checkExtParaRefsTo DkLaw.D.A20260070029.law extRefs_A20260070029_0 = expectedExtFaults_A20260070029_0 := by decide +kernel

end DkLaw.C.B20170093205
