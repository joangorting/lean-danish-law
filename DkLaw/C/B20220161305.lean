import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20190077929
import DkLaw.D.A20190078029

namespace DkLaw.C.B20220161305
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20190077929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190077929", "36", 2⟩, ⟨"Indledning (hjemmel)", "A20190077929", "36", 4⟩, ⟨"Indledning (hjemmel)", "A20190077929", "36", 6⟩]
def expectedExtFaults_A20190077929_0 : List ParaFault := []
theorem ext_verified_A20190077929_0 : checkExtParaRefsTo DkLaw.D.A20190077929.law extRefs_A20190077929_0 = expectedExtFaults_A20190077929_0 := by decide +kernel

def extRefs_A20190078029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190078029", "32", 2⟩, ⟨"Indledning (hjemmel)", "A20190078029", "32", 4⟩, ⟨"Indledning (hjemmel)", "A20190078029", "32", 6⟩]
def expectedExtFaults_A20190078029_0 : List ParaFault := []
theorem ext_verified_A20190078029_0 : checkExtParaRefsTo DkLaw.D.A20190078029.law extRefs_A20190078029_0 = expectedExtFaults_A20190078029_0 := by decide +kernel

end DkLaw.C.B20220161305
