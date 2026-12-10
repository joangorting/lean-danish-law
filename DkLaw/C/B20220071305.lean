import DkLaw.Basic
import DkLaw.D.A20200185330

namespace DkLaw.C.B20220071305
open DkLaw

def extRefs_A20200185330_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200185330", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20200185330", "12", 7⟩, ⟨"Indledning (hjemmel)", "A20200185330", "12 b", 6⟩, ⟨"Indledning (hjemmel)", "A20200185330", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20200185330", "17", 0⟩]
def expectedExtFaults_A20200185330_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20200185330 § 12 b", "missing_para"⟩]
theorem ext_verified_A20200185330_0 : checkExtParaRefsTo DkLaw.D.A20200185330.law extRefs_A20200185330_0 = expectedExtFaults_A20200185330_0 := by decide +kernel

end DkLaw.C.B20220071305
